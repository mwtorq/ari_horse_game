import SceneKit
import UIKit

/// Soft HT SoftFieldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFieldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFbiBlooms(on: root)
        addFbiStems(on: root)
        addFbiLeaves(on: root)
        addFbiBees(on: root)
        addFbiDew(on: root)
        addFbiGrass(on: root)
        addFbiButterfly(on: root)
        addFbiStone(on: root)
        addFbiSoil(on: root)
        addFbiCloth(on: root)
        addFbiBase(on: root)
        addFbiShadow(on: root)
        polishSoftFieldMossCrestMaterials(on: root)
    }

    private static func addFbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFieldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbiStems(on root: SCNNode) {
        if root.childNode(withName: "htFbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFieldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFieldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFbiBees(on root: SCNNode) {
        if root.childNode(withName: "htFbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFieldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbiDew(on root: SCNNode) {
        if root.childNode(withName: "htFbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFieldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htFbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFieldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFieldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFbiStone(on root: SCNNode) {
        if root.childNode(withName: "htFbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFieldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htFbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFieldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htFbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFieldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbiBase(on root: SCNNode) {
        if root.childNode(withName: "htFbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFieldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htFbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFbiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFieldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFieldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
