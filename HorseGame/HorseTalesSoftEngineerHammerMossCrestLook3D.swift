import SceneKit
import UIKit

/// Soft HT SoftEngineerHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEngineerHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAOBlooms(on: root)
        addDAOStems(on: root)
        addDAOLeaves(on: root)
        addDAOBees(on: root)
        addDAODew(on: root)
        addDAOGrass(on: root)
        addDAOButterfly(on: root)
        addDAOStone(on: root)
        addDAOSoil(on: root)
        addDAOCloth(on: root)
        addDAOBase(on: root)
        addDAOShadow(on: root)
        polishSoftEngineerHammerMossCrestMaterials(on: root)
    }

    private static func addDAOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEngineerHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAOStems(on root: SCNNode) {
        if root.childNode(withName: "htDAOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEngineerHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEngineerHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAOBees(on root: SCNNode) {
        if root.childNode(withName: "htDAOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEngineerHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAODew(on root: SCNNode) {
        if root.childNode(withName: "htDAODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEngineerHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEngineerHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEngineerHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAOStone(on root: SCNNode) {
        if root.childNode(withName: "htDAOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEngineerHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEngineerHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEngineerHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAOBase(on root: SCNNode) {
        if root.childNode(withName: "htDAOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEngineerHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEngineerHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEngineerHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
