import SceneKit
import UIKit

/// Soft HT SoftWeatherstripTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeatherstripTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESDBlooms(on: root)
        addESDStems(on: root)
        addESDLeaves(on: root)
        addESDBees(on: root)
        addESDDew(on: root)
        addESDGrass(on: root)
        addESDButterfly(on: root)
        addESDStone(on: root)
        addESDSoil(on: root)
        addESDCloth(on: root)
        addESDBase(on: root)
        addESDShadow(on: root)
        polishSoftWeatherstripTapeMossCrestMaterials(on: root)
    }

    private static func addESDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeatherstripTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESDStems(on root: SCNNode) {
        if root.childNode(withName: "htESDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeatherstripTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeatherstripTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESDBees(on root: SCNNode) {
        if root.childNode(withName: "htESDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeatherstripTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESDDew(on root: SCNNode) {
        if root.childNode(withName: "htESDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeatherstripTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESDGrass(on root: SCNNode) {
        if root.childNode(withName: "htESDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeatherstripTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeatherstripTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESDStone(on root: SCNNode) {
        if root.childNode(withName: "htESDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeatherstripTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESDSoil(on root: SCNNode) {
        if root.childNode(withName: "htESDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWeatherstripTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESDCloth(on root: SCNNode) {
        if root.childNode(withName: "htESDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWeatherstripTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESDBase(on root: SCNNode) {
        if root.childNode(withName: "htESDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWeatherstripTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESDShadow(on root: SCNNode) {
        if root.childNode(withName: "htESDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWeatherstripTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeatherstripTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
