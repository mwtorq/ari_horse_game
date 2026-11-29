import SceneKit
import UIKit

/// Soft HT SoftBridleSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOTBlooms(on: root)
        addHOTStems(on: root)
        addHOTLeaves(on: root)
        addHOTBees(on: root)
        addHOTDew(on: root)
        addHOTGrass(on: root)
        addHOTButterfly(on: root)
        addHOTStone(on: root)
        addHOTSoil(on: root)
        addHOTCloth(on: root)
        addHOTBase(on: root)
        addHOTShadow(on: root)
        polishSoftBridleSignMossCrestMaterials(on: root)
    }

    private static func addHOTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOTStems(on root: SCNNode) {
        if root.childNode(withName: "htHOTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOTBees(on root: SCNNode) {
        if root.childNode(withName: "htHOTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOTDew(on root: SCNNode) {
        if root.childNode(withName: "htHOTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOTStone(on root: SCNNode) {
        if root.childNode(withName: "htHOTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBridleSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBridleSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOTBase(on root: SCNNode) {
        if root.childNode(withName: "htHOTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBridleSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBridleSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
