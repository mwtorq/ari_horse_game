import SceneKit
import UIKit

/// Soft HT SoftMasonJarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMasonJarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSbuBlooms(on: root)
        addSbuStems(on: root)
        addSbuLeaves(on: root)
        addSbuBees(on: root)
        addSbuDew(on: root)
        addSbuGrass(on: root)
        addSbuButterfly(on: root)
        addSbuStone(on: root)
        addSbuSoil(on: root)
        addSbuCloth(on: root)
        addSbuBase(on: root)
        addSbuShadow(on: root)
        polishSoftMasonJarMossCrestMaterials(on: root)
    }

    private static func addSbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbuBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMasonJarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbuStems(on root: SCNNode) {
        if root.childNode(withName: "htSbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbuStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMasonJarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbuLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMasonJarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbuBees(on root: SCNNode) {
        if root.childNode(withName: "htSbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbuBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMasonJarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbuDew(on root: SCNNode) {
        if root.childNode(withName: "htSbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbuDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMasonJarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbuGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMasonJarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbuButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMasonJarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbuStone(on root: SCNNode) {
        if root.childNode(withName: "htSbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbuStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMasonJarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbuSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMasonJarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbuCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMasonJarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbuBase(on root: SCNNode) {
        if root.childNode(withName: "htSbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbuBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMasonJarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbuShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMasonJarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMasonJarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
