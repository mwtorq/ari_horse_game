import SceneKit
import UIKit

/// Soft HT SoftDoorSkinHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDoorSkinHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETOBlooms(on: root)
        addETOStems(on: root)
        addETOLeaves(on: root)
        addETOBees(on: root)
        addETODew(on: root)
        addETOGrass(on: root)
        addETOButterfly(on: root)
        addETOStone(on: root)
        addETOSoil(on: root)
        addETOCloth(on: root)
        addETOBase(on: root)
        addETOShadow(on: root)
        polishSoftDoorSkinHammerMossCrestMaterials(on: root)
    }

    private static func addETOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDoorSkinHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETOStems(on root: SCNNode) {
        if root.childNode(withName: "htETOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDoorSkinHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDoorSkinHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETOBees(on root: SCNNode) {
        if root.childNode(withName: "htETOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDoorSkinHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETODew(on root: SCNNode) {
        if root.childNode(withName: "htETODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDoorSkinHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETOGrass(on root: SCNNode) {
        if root.childNode(withName: "htETOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDoorSkinHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDoorSkinHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETOStone(on root: SCNNode) {
        if root.childNode(withName: "htETOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDoorSkinHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETOSoil(on root: SCNNode) {
        if root.childNode(withName: "htETOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDoorSkinHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETOCloth(on root: SCNNode) {
        if root.childNode(withName: "htETOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDoorSkinHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETOBase(on root: SCNNode) {
        if root.childNode(withName: "htETOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDoorSkinHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETOShadow(on root: SCNNode) {
        if root.childNode(withName: "htETOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDoorSkinHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDoorSkinHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
