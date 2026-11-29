import SceneKit
import UIKit

/// Soft HT SoftBirdseyeBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBirdseyeBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQyyBlooms(on: root)
        addQyyStems(on: root)
        addQyyLeaves(on: root)
        addQyyBees(on: root)
        addQyyDew(on: root)
        addQyyGrass(on: root)
        addQyyButterfly(on: root)
        addQyyStone(on: root)
        addQyySoil(on: root)
        addQyyCloth(on: root)
        addQyyBase(on: root)
        addQyyShadow(on: root)
        polishSoftBirdseyeBloomCrestMaterials(on: root)
    }

    private static func addQyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyyBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBirdseyeBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQyyStems(on root: SCNNode) {
        if root.childNode(withName: "htQyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyyStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBirdseyeBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyyLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBirdseyeBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQyyBees(on root: SCNNode) {
        if root.childNode(withName: "htQyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyyBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBirdseyeBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQyyDew(on root: SCNNode) {
        if root.childNode(withName: "htQyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyyDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBirdseyeBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htQyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyyGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBirdseyeBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyyButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBirdseyeBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQyyStone(on root: SCNNode) {
        if root.childNode(withName: "htQyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyyStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBirdseyeBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQyySoil(on root: SCNNode) {
        if root.childNode(withName: "htQyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyySoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBirdseyeBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htQyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyyCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBirdseyeBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQyyBase(on root: SCNNode) {
        if root.childNode(withName: "htQyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyyBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBirdseyeBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htQyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQyyShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBirdseyeBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBirdseyeBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
