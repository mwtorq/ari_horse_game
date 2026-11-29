import SceneKit
import UIKit

/// Soft HT SoftMorningGloryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMorningGloryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDcqBlooms(on: root)
        addDcqStems(on: root)
        addDcqLeaves(on: root)
        addDcqBees(on: root)
        addDcqDew(on: root)
        addDcqGrass(on: root)
        addDcqButterfly(on: root)
        addDcqStone(on: root)
        addDcqSoil(on: root)
        addDcqCloth(on: root)
        addDcqBase(on: root)
        addDcqShadow(on: root)
        polishSoftMorningGloryMossCrestMaterials(on: root)
    }

    private static func addDcqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDcqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDcqBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMorningGloryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDcqStems(on root: SCNNode) {
        if root.childNode(withName: "htDcqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDcqStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMorningGloryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDcqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDcqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDcqLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMorningGloryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDcqBees(on root: SCNNode) {
        if root.childNode(withName: "htDcqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDcqBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMorningGloryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDcqDew(on root: SCNNode) {
        if root.childNode(withName: "htDcqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDcqDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMorningGloryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDcqGrass(on root: SCNNode) {
        if root.childNode(withName: "htDcqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDcqGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMorningGloryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDcqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDcqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDcqButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMorningGloryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDcqStone(on root: SCNNode) {
        if root.childNode(withName: "htDcqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDcqStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMorningGloryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDcqSoil(on root: SCNNode) {
        if root.childNode(withName: "htDcqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDcqSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMorningGloryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDcqCloth(on root: SCNNode) {
        if root.childNode(withName: "htDcqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDcqCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMorningGloryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDcqBase(on root: SCNNode) {
        if root.childNode(withName: "htDcqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDcqBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMorningGloryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDcqShadow(on root: SCNNode) {
        if root.childNode(withName: "htDcqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDcqShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMorningGloryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMorningGloryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
