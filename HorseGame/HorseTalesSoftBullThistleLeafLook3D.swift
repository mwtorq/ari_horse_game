import SceneKit
import UIKit

/// Soft HT SoftBullThistleLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBullThistleLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addBtlBlooms(on: root)
        addBtlStems(on: root)
        addBtlLeaves(on: root)
        addBtlBees(on: root)
        addBtlDew(on: root)
        addBtlGrass(on: root)
        addBtlButterfly(on: root)
        addBtlStone(on: root)
        addBtlSoil(on: root)
        addBtlCloth(on: root)
        addBtlBase(on: root)
        addBtlShadow(on: root)
        polishSoftBullThistleLeafMaterials(on: root)
    }

    private static func addBtlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBtlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBullThistleLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtlStems(on root: SCNNode) {
        if root.childNode(withName: "htBtlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBullThistleLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBtlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBullThistleLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBtlBees(on root: SCNNode) {
        if root.childNode(withName: "htBtlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBullThistleLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtlDew(on root: SCNNode) {
        if root.childNode(withName: "htBtlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBullThistleLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBtlGrass(on root: SCNNode) {
        if root.childNode(withName: "htBtlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBullThistleLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBtlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBtlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBullThistleLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtlStone(on root: SCNNode) {
        if root.childNode(withName: "htBtlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBullThistleLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtlSoil(on root: SCNNode) {
        if root.childNode(withName: "htBtlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBullThistleLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtlCloth(on root: SCNNode) {
        if root.childNode(withName: "htBtlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBullThistleLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtlBase(on root: SCNNode) {
        if root.childNode(withName: "htBtlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBullThistleLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtlShadow(on root: SCNNode) {
        if root.childNode(withName: "htBtlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBullThistleLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBullThistleLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
