import SceneKit
import UIKit

/// Soft HT SoftNumberPinShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberPinShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTFBlooms(on: root)
        addFTFStems(on: root)
        addFTFLeaves(on: root)
        addFTFBees(on: root)
        addFTFDew(on: root)
        addFTFGrass(on: root)
        addFTFButterfly(on: root)
        addFTFStone(on: root)
        addFTFSoil(on: root)
        addFTFCloth(on: root)
        addFTFBase(on: root)
        addFTFShadow(on: root)
        polishSoftNumberPinShowMossCrestMaterials(on: root)
    }

    private static func addFTFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberPinShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTFStems(on root: SCNNode) {
        if root.childNode(withName: "htFTFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberPinShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberPinShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTFBees(on root: SCNNode) {
        if root.childNode(withName: "htFTFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberPinShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTFDew(on root: SCNNode) {
        if root.childNode(withName: "htFTFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberPinShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberPinShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberPinShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTFStone(on root: SCNNode) {
        if root.childNode(withName: "htFTFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberPinShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberPinShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberPinShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTFBase(on root: SCNNode) {
        if root.childNode(withName: "htFTFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberPinShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNumberPinShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberPinShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
