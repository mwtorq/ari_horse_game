import SceneKit
import UIKit

/// Soft HT SoftMapleSyrupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMapleSyrupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUTBlooms(on: root)
        addDUTStems(on: root)
        addDUTLeaves(on: root)
        addDUTBees(on: root)
        addDUTDew(on: root)
        addDUTGrass(on: root)
        addDUTButterfly(on: root)
        addDUTStone(on: root)
        addDUTSoil(on: root)
        addDUTCloth(on: root)
        addDUTBase(on: root)
        addDUTShadow(on: root)
        polishSoftMapleSyrupMossCrestMaterials(on: root)
    }

    private static func addDUTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMapleSyrupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUTStems(on root: SCNNode) {
        if root.childNode(withName: "htDUTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMapleSyrupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMapleSyrupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUTBees(on root: SCNNode) {
        if root.childNode(withName: "htDUTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMapleSyrupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUTDew(on root: SCNNode) {
        if root.childNode(withName: "htDUTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMapleSyrupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMapleSyrupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMapleSyrupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUTStone(on root: SCNNode) {
        if root.childNode(withName: "htDUTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMapleSyrupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMapleSyrupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMapleSyrupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUTBase(on root: SCNNode) {
        if root.childNode(withName: "htDUTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMapleSyrupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMapleSyrupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMapleSyrupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
