import SceneKit
import UIKit

/// Soft HT SoftCoreTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXSBlooms(on: root)
        addJXSStems(on: root)
        addJXSLeaves(on: root)
        addJXSBees(on: root)
        addJXSDew(on: root)
        addJXSGrass(on: root)
        addJXSButterfly(on: root)
        addJXSStone(on: root)
        addJXSSoil(on: root)
        addJXSCloth(on: root)
        addJXSBase(on: root)
        addJXSShadow(on: root)
        polishSoftCoreTagBarnMossCrestMaterials(on: root)
    }

    private static func addJXSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXSStems(on root: SCNNode) {
        if root.childNode(withName: "htJXSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXSBees(on root: SCNNode) {
        if root.childNode(withName: "htJXSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXSDew(on root: SCNNode) {
        if root.childNode(withName: "htJXSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXSStone(on root: SCNNode) {
        if root.childNode(withName: "htJXSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXSBase(on root: SCNNode) {
        if root.childNode(withName: "htJXSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
