import SceneKit
import UIKit

/// Soft HT SoftPussyWillowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPussyWillowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNbiBlooms(on: root)
        addNbiStems(on: root)
        addNbiLeaves(on: root)
        addNbiBees(on: root)
        addNbiDew(on: root)
        addNbiGrass(on: root)
        addNbiButterfly(on: root)
        addNbiStone(on: root)
        addNbiSoil(on: root)
        addNbiCloth(on: root)
        addNbiBase(on: root)
        addNbiShadow(on: root)
        polishSoftPussyWillowMossCrestMaterials(on: root)
    }

    private static func addNbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPussyWillowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbiStems(on root: SCNNode) {
        if root.childNode(withName: "htNbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPussyWillowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPussyWillowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNbiBees(on root: SCNNode) {
        if root.childNode(withName: "htNbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPussyWillowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbiDew(on root: SCNNode) {
        if root.childNode(withName: "htNbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPussyWillowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htNbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPussyWillowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPussyWillowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbiStone(on root: SCNNode) {
        if root.childNode(withName: "htNbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPussyWillowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htNbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPussyWillowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htNbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPussyWillowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbiBase(on root: SCNNode) {
        if root.childNode(withName: "htNbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPussyWillowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htNbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPussyWillowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPussyWillowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
