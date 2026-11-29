import SceneKit
import UIKit

/// Soft HT SoftHazelGrouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHazelGrouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNOBlooms(on: root)
        addBNOStems(on: root)
        addBNOLeaves(on: root)
        addBNOBees(on: root)
        addBNODew(on: root)
        addBNOGrass(on: root)
        addBNOButterfly(on: root)
        addBNOStone(on: root)
        addBNOSoil(on: root)
        addBNOCloth(on: root)
        addBNOBase(on: root)
        addBNOShadow(on: root)
        polishSoftHazelGrouseMossCrestMaterials(on: root)
    }

    private static func addBNOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHazelGrouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNOStems(on root: SCNNode) {
        if root.childNode(withName: "htBNOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHazelGrouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHazelGrouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNOBees(on root: SCNNode) {
        if root.childNode(withName: "htBNOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHazelGrouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNODew(on root: SCNNode) {
        if root.childNode(withName: "htBNODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHazelGrouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHazelGrouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHazelGrouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNOStone(on root: SCNNode) {
        if root.childNode(withName: "htBNOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHazelGrouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHazelGrouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHazelGrouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNOBase(on root: SCNNode) {
        if root.childNode(withName: "htBNOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHazelGrouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHazelGrouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHazelGrouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
