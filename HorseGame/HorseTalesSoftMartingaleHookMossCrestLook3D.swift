import SceneKit
import UIKit

/// Soft HT SoftMartingaleHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXTBlooms(on: root)
        addHXTStems(on: root)
        addHXTLeaves(on: root)
        addHXTBees(on: root)
        addHXTDew(on: root)
        addHXTGrass(on: root)
        addHXTButterfly(on: root)
        addHXTStone(on: root)
        addHXTSoil(on: root)
        addHXTCloth(on: root)
        addHXTBase(on: root)
        addHXTShadow(on: root)
        polishSoftMartingaleHookMossCrestMaterials(on: root)
    }

    private static func addHXTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXTStems(on root: SCNNode) {
        if root.childNode(withName: "htHXTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXTBees(on root: SCNNode) {
        if root.childNode(withName: "htHXTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXTDew(on root: SCNNode) {
        if root.childNode(withName: "htHXTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXTStone(on root: SCNNode) {
        if root.childNode(withName: "htHXTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXTBase(on root: SCNNode) {
        if root.childNode(withName: "htHXTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
