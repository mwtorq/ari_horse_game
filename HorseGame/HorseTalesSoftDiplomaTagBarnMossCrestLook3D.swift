import SceneKit
import UIKit

/// Soft HT SoftDiplomaTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNWBlooms(on: root)
        addJNWStems(on: root)
        addJNWLeaves(on: root)
        addJNWBees(on: root)
        addJNWDew(on: root)
        addJNWGrass(on: root)
        addJNWButterfly(on: root)
        addJNWStone(on: root)
        addJNWSoil(on: root)
        addJNWCloth(on: root)
        addJNWBase(on: root)
        addJNWShadow(on: root)
        polishSoftDiplomaTagBarnMossCrestMaterials(on: root)
    }

    private static func addJNWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNWStems(on root: SCNNode) {
        if root.childNode(withName: "htJNWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNWBees(on root: SCNNode) {
        if root.childNode(withName: "htJNWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNWDew(on root: SCNNode) {
        if root.childNode(withName: "htJNWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNWStone(on root: SCNNode) {
        if root.childNode(withName: "htJNWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiplomaTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiplomaTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNWBase(on root: SCNNode) {
        if root.childNode(withName: "htJNWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiplomaTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiplomaTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
