import SceneKit
import UIKit

/// Soft HT SoftBaucherSnaffleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBaucherSnaffleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFIBBlooms(on: root)
        addFIBStems(on: root)
        addFIBLeaves(on: root)
        addFIBBees(on: root)
        addFIBDew(on: root)
        addFIBGrass(on: root)
        addFIBButterfly(on: root)
        addFIBStone(on: root)
        addFIBSoil(on: root)
        addFIBCloth(on: root)
        addFIBBase(on: root)
        addFIBShadow(on: root)
        polishSoftBaucherSnaffleMossCrestMaterials(on: root)
    }

    private static func addFIBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFIBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBaucherSnaffleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIBStems(on root: SCNNode) {
        if root.childNode(withName: "htFIBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBaucherSnaffleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFIBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBaucherSnaffleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFIBBees(on root: SCNNode) {
        if root.childNode(withName: "htFIBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBaucherSnaffleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIBDew(on root: SCNNode) {
        if root.childNode(withName: "htFIBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBaucherSnaffleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFIBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFIBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBaucherSnaffleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFIBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFIBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBaucherSnaffleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFIBStone(on root: SCNNode) {
        if root.childNode(withName: "htFIBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBaucherSnaffleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFIBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFIBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBaucherSnaffleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFIBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBaucherSnaffleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIBBase(on root: SCNNode) {
        if root.childNode(withName: "htFIBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBaucherSnaffleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFIBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFIBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFIBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBaucherSnaffleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBaucherSnaffleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
