import SceneKit
import UIKit

/// Soft HT SoftFantailDoveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFantailDoveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOQBlooms(on: root)
        addBOQStems(on: root)
        addBOQLeaves(on: root)
        addBOQBees(on: root)
        addBOQDew(on: root)
        addBOQGrass(on: root)
        addBOQButterfly(on: root)
        addBOQStone(on: root)
        addBOQSoil(on: root)
        addBOQCloth(on: root)
        addBOQBase(on: root)
        addBOQShadow(on: root)
        polishSoftFantailDoveMossCrestMaterials(on: root)
    }

    private static func addBOQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOQBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFantailDoveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOQStems(on root: SCNNode) {
        if root.childNode(withName: "htBOQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOQStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFantailDoveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOQLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFantailDoveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOQBees(on root: SCNNode) {
        if root.childNode(withName: "htBOQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOQBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFantailDoveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOQDew(on root: SCNNode) {
        if root.childNode(withName: "htBOQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOQDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFantailDoveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOQGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFantailDoveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOQButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFantailDoveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOQStone(on root: SCNNode) {
        if root.childNode(withName: "htBOQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOQStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFantailDoveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOQSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFantailDoveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOQCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFantailDoveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOQBase(on root: SCNNode) {
        if root.childNode(withName: "htBOQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOQBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFantailDoveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOQShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFantailDoveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFantailDoveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
