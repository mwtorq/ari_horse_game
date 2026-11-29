import SceneKit
import UIKit

/// Soft HT SoftCapCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWWBlooms(on: root)
        addJWWStems(on: root)
        addJWWLeaves(on: root)
        addJWWBees(on: root)
        addJWWDew(on: root)
        addJWWGrass(on: root)
        addJWWButterfly(on: root)
        addJWWStone(on: root)
        addJWWSoil(on: root)
        addJWWCloth(on: root)
        addJWWBase(on: root)
        addJWWShadow(on: root)
        polishSoftCapCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJWWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWWStems(on root: SCNNode) {
        if root.childNode(withName: "htJWWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWWBees(on root: SCNNode) {
        if root.childNode(withName: "htJWWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWWDew(on root: SCNNode) {
        if root.childNode(withName: "htJWWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWWStone(on root: SCNNode) {
        if root.childNode(withName: "htJWWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWWBase(on root: SCNNode) {
        if root.childNode(withName: "htJWWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCapCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
