import SceneKit
import UIKit

/// Soft HT SoftCapTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWMBlooms(on: root)
        addJWMStems(on: root)
        addJWMLeaves(on: root)
        addJWMBees(on: root)
        addJWMDew(on: root)
        addJWMGrass(on: root)
        addJWMButterfly(on: root)
        addJWMStone(on: root)
        addJWMSoil(on: root)
        addJWMCloth(on: root)
        addJWMBase(on: root)
        addJWMShadow(on: root)
        polishSoftCapTagBarnMossCrestMaterials(on: root)
    }

    private static func addJWMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWMStems(on root: SCNNode) {
        if root.childNode(withName: "htJWMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWMBees(on root: SCNNode) {
        if root.childNode(withName: "htJWMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWMDew(on root: SCNNode) {
        if root.childNode(withName: "htJWMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWMStone(on root: SCNNode) {
        if root.childNode(withName: "htJWMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWMBase(on root: SCNNode) {
        if root.childNode(withName: "htJWMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
