import SceneKit
import UIKit

/// Soft HT SoftBoltCutterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoltCutterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWSBlooms(on: root)
        addCWSStems(on: root)
        addCWSLeaves(on: root)
        addCWSBees(on: root)
        addCWSDew(on: root)
        addCWSGrass(on: root)
        addCWSButterfly(on: root)
        addCWSStone(on: root)
        addCWSSoil(on: root)
        addCWSCloth(on: root)
        addCWSBase(on: root)
        addCWSShadow(on: root)
        polishSoftBoltCutterMossCrestMaterials(on: root)
    }

    private static func addCWSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWSBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoltCutterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWSStems(on root: SCNNode) {
        if root.childNode(withName: "htCWSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWSStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoltCutterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWSLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoltCutterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWSBees(on root: SCNNode) {
        if root.childNode(withName: "htCWSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWSBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoltCutterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWSDew(on root: SCNNode) {
        if root.childNode(withName: "htCWSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWSDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoltCutterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWSGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoltCutterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWSButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoltCutterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWSStone(on root: SCNNode) {
        if root.childNode(withName: "htCWSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWSStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoltCutterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWSSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoltCutterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWSCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoltCutterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWSBase(on root: SCNNode) {
        if root.childNode(withName: "htCWSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWSBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoltCutterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWSShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoltCutterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoltCutterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
