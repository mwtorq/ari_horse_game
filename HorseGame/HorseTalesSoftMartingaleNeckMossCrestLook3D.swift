import SceneKit
import UIKit

/// Soft HT SoftMartingaleNeckMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleNeckMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYNBlooms(on: root)
        addHYNStems(on: root)
        addHYNLeaves(on: root)
        addHYNBees(on: root)
        addHYNDew(on: root)
        addHYNGrass(on: root)
        addHYNButterfly(on: root)
        addHYNStone(on: root)
        addHYNSoil(on: root)
        addHYNCloth(on: root)
        addHYNBase(on: root)
        addHYNShadow(on: root)
        polishSoftMartingaleNeckMossCrestMaterials(on: root)
    }

    private static func addHYNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleNeckMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYNStems(on root: SCNNode) {
        if root.childNode(withName: "htHYNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleNeckMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleNeckMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYNBees(on root: SCNNode) {
        if root.childNode(withName: "htHYNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleNeckMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYNDew(on root: SCNNode) {
        if root.childNode(withName: "htHYNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleNeckMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleNeckMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleNeckMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYNStone(on root: SCNNode) {
        if root.childNode(withName: "htHYNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleNeckMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleNeckMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleNeckMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYNBase(on root: SCNNode) {
        if root.childNode(withName: "htHYNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleNeckMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleNeckMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleNeckMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
