import SceneKit
import UIKit

/// Soft HT SoftShelterWallBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShelterWallBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYBBlooms(on: root)
        addFYBStems(on: root)
        addFYBLeaves(on: root)
        addFYBBees(on: root)
        addFYBDew(on: root)
        addFYBGrass(on: root)
        addFYBButterfly(on: root)
        addFYBStone(on: root)
        addFYBSoil(on: root)
        addFYBCloth(on: root)
        addFYBBase(on: root)
        addFYBShadow(on: root)
        polishSoftShelterWallBarnMossCrestMaterials(on: root)
    }

    private static func addFYBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShelterWallBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYBStems(on root: SCNNode) {
        if root.childNode(withName: "htFYBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShelterWallBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShelterWallBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYBBees(on root: SCNNode) {
        if root.childNode(withName: "htFYBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShelterWallBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYBDew(on root: SCNNode) {
        if root.childNode(withName: "htFYBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShelterWallBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShelterWallBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShelterWallBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYBStone(on root: SCNNode) {
        if root.childNode(withName: "htFYBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShelterWallBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShelterWallBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShelterWallBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYBBase(on root: SCNNode) {
        if root.childNode(withName: "htFYBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShelterWallBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShelterWallBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShelterWallBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
