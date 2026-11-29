import SceneKit
import UIKit

/// Soft HT SoftBeetSlicerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeetSlicerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSQBlooms(on: root)
        addBSQStems(on: root)
        addBSQLeaves(on: root)
        addBSQBees(on: root)
        addBSQDew(on: root)
        addBSQGrass(on: root)
        addBSQButterfly(on: root)
        addBSQStone(on: root)
        addBSQSoil(on: root)
        addBSQCloth(on: root)
        addBSQBase(on: root)
        addBSQShadow(on: root)
        polishSoftBeetSlicerMossCrestMaterials(on: root)
    }

    private static func addBSQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeetSlicerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSQStems(on root: SCNNode) {
        if root.childNode(withName: "htBSQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeetSlicerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeetSlicerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSQBees(on root: SCNNode) {
        if root.childNode(withName: "htBSQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeetSlicerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSQDew(on root: SCNNode) {
        if root.childNode(withName: "htBSQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeetSlicerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeetSlicerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeetSlicerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSQStone(on root: SCNNode) {
        if root.childNode(withName: "htBSQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeetSlicerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBeetSlicerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBeetSlicerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSQBase(on root: SCNNode) {
        if root.childNode(withName: "htBSQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBeetSlicerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBeetSlicerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeetSlicerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
