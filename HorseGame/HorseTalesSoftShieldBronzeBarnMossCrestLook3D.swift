import SceneKit
import UIKit

/// Soft HT SoftShieldBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOSBlooms(on: root)
        addJOSStems(on: root)
        addJOSLeaves(on: root)
        addJOSBees(on: root)
        addJOSDew(on: root)
        addJOSGrass(on: root)
        addJOSButterfly(on: root)
        addJOSStone(on: root)
        addJOSSoil(on: root)
        addJOSCloth(on: root)
        addJOSBase(on: root)
        addJOSShadow(on: root)
        polishSoftShieldBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJOSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOSStems(on root: SCNNode) {
        if root.childNode(withName: "htJOSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOSBees(on root: SCNNode) {
        if root.childNode(withName: "htJOSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOSDew(on root: SCNNode) {
        if root.childNode(withName: "htJOSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOSStone(on root: SCNNode) {
        if root.childNode(withName: "htJOSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShieldBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShieldBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOSBase(on root: SCNNode) {
        if root.childNode(withName: "htJOSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShieldBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShieldBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
