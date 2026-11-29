import SceneKit
import UIKit

/// Soft HT SoftLiatrisLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLiatrisLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addLtlBlooms(on: root)
        addLtlStems(on: root)
        addLtlLeaves(on: root)
        addLtlBees(on: root)
        addLtlDew(on: root)
        addLtlGrass(on: root)
        addLtlButterfly(on: root)
        addLtlStone(on: root)
        addLtlSoil(on: root)
        addLtlCloth(on: root)
        addLtlBase(on: root)
        addLtlShadow(on: root)
        polishSoftLiatrisLeafMaterials(on: root)
    }

    private static func addLtlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLtlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtlBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLiatrisLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtlStems(on root: SCNNode) {
        if root.childNode(withName: "htLtlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtlStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLiatrisLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLtlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLtlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtlLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLiatrisLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLtlBees(on root: SCNNode) {
        if root.childNode(withName: "htLtlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtlBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLiatrisLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtlDew(on root: SCNNode) {
        if root.childNode(withName: "htLtlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtlDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLiatrisLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLtlGrass(on root: SCNNode) {
        if root.childNode(withName: "htLtlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtlGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLiatrisLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLtlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLtlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtlButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLiatrisLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLtlStone(on root: SCNNode) {
        if root.childNode(withName: "htLtlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtlStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLiatrisLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLtlSoil(on root: SCNNode) {
        if root.childNode(withName: "htLtlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtlSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLiatrisLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtlCloth(on root: SCNNode) {
        if root.childNode(withName: "htLtlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtlCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLiatrisLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtlBase(on root: SCNNode) {
        if root.childNode(withName: "htLtlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtlBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLiatrisLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLtlShadow(on root: SCNNode) {
        if root.childNode(withName: "htLtlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLtlShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLiatrisLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLiatrisLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
