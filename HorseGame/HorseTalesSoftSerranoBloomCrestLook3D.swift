import SceneKit
import UIKit

/// Soft HT SoftSerranoBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSerranoBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOmmBlooms(on: root)
        addOmmStems(on: root)
        addOmmLeaves(on: root)
        addOmmBees(on: root)
        addOmmDew(on: root)
        addOmmGrass(on: root)
        addOmmButterfly(on: root)
        addOmmStone(on: root)
        addOmmSoil(on: root)
        addOmmCloth(on: root)
        addOmmBase(on: root)
        addOmmShadow(on: root)
        polishSoftSerranoBloomCrestMaterials(on: root)
    }

    private static func addOmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmmBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSerranoBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOmmStems(on root: SCNNode) {
        if root.childNode(withName: "htOmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmmStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSerranoBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmmLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSerranoBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOmmBees(on root: SCNNode) {
        if root.childNode(withName: "htOmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmmBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSerranoBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOmmDew(on root: SCNNode) {
        if root.childNode(withName: "htOmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmmDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSerranoBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htOmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmmGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSerranoBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmmButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSerranoBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOmmStone(on root: SCNNode) {
        if root.childNode(withName: "htOmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmmStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSerranoBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htOmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmmSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSerranoBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htOmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmmCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSerranoBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOmmBase(on root: SCNNode) {
        if root.childNode(withName: "htOmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmmBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSerranoBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htOmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOmmShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSerranoBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSerranoBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
