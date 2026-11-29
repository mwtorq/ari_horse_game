import SceneKit
import UIKit

/// Soft HT SoftBendMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBendMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZbiBlooms(on: root)
        addZbiStems(on: root)
        addZbiLeaves(on: root)
        addZbiBees(on: root)
        addZbiDew(on: root)
        addZbiGrass(on: root)
        addZbiButterfly(on: root)
        addZbiStone(on: root)
        addZbiSoil(on: root)
        addZbiCloth(on: root)
        addZbiBase(on: root)
        addZbiShadow(on: root)
        polishSoftBendMossCrestMaterials(on: root)
    }

    private static func addZbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBendMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbiStems(on root: SCNNode) {
        if root.childNode(withName: "htZbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBendMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBendMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZbiBees(on root: SCNNode) {
        if root.childNode(withName: "htZbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBendMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbiDew(on root: SCNNode) {
        if root.childNode(withName: "htZbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBendMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htZbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBendMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBendMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZbiStone(on root: SCNNode) {
        if root.childNode(withName: "htZbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBendMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htZbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBendMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htZbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBendMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbiBase(on root: SCNNode) {
        if root.childNode(withName: "htZbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBendMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htZbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZbiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBendMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBendMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
