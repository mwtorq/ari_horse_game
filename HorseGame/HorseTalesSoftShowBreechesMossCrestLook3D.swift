import SceneKit
import UIKit

/// Soft HT SoftShowBreechesMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShowBreechesMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBENBlooms(on: root)
        addBENStems(on: root)
        addBENLeaves(on: root)
        addBENBees(on: root)
        addBENDew(on: root)
        addBENGrass(on: root)
        addBENButterfly(on: root)
        addBENStone(on: root)
        addBENSoil(on: root)
        addBENCloth(on: root)
        addBENBase(on: root)
        addBENShadow(on: root)
        polishSoftShowBreechesMossCrestMaterials(on: root)
    }

    private static func addBENBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBENBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBENBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShowBreechesMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBENStems(on root: SCNNode) {
        if root.childNode(withName: "htBENStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBENStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShowBreechesMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBENLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBENLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBENLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShowBreechesMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBENBees(on root: SCNNode) {
        if root.childNode(withName: "htBENBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBENBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShowBreechesMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBENDew(on root: SCNNode) {
        if root.childNode(withName: "htBENDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBENDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShowBreechesMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBENGrass(on root: SCNNode) {
        if root.childNode(withName: "htBENGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBENGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShowBreechesMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBENButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBENButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBENButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShowBreechesMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBENStone(on root: SCNNode) {
        if root.childNode(withName: "htBENStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBENStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShowBreechesMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBENSoil(on root: SCNNode) {
        if root.childNode(withName: "htBENSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBENSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShowBreechesMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBENCloth(on root: SCNNode) {
        if root.childNode(withName: "htBENCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBENCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShowBreechesMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBENBase(on root: SCNNode) {
        if root.childNode(withName: "htBENBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBENBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShowBreechesMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBENShadow(on root: SCNNode) {
        if root.childNode(withName: "htBENShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBENShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShowBreechesMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShowBreechesMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
