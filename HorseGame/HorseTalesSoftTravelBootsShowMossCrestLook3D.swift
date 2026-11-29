import SceneKit
import UIKit

/// Soft HT SoftTravelBootsShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTravelBootsShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTRBlooms(on: root)
        addFTRStems(on: root)
        addFTRLeaves(on: root)
        addFTRBees(on: root)
        addFTRDew(on: root)
        addFTRGrass(on: root)
        addFTRButterfly(on: root)
        addFTRStone(on: root)
        addFTRSoil(on: root)
        addFTRCloth(on: root)
        addFTRBase(on: root)
        addFTRShadow(on: root)
        polishSoftTravelBootsShowMossCrestMaterials(on: root)
    }

    private static func addFTRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTravelBootsShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTRStems(on root: SCNNode) {
        if root.childNode(withName: "htFTRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTravelBootsShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTravelBootsShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTRBees(on root: SCNNode) {
        if root.childNode(withName: "htFTRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTravelBootsShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTRDew(on root: SCNNode) {
        if root.childNode(withName: "htFTRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTravelBootsShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTravelBootsShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTravelBootsShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTRStone(on root: SCNNode) {
        if root.childNode(withName: "htFTRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTravelBootsShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTravelBootsShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTravelBootsShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTRBase(on root: SCNNode) {
        if root.childNode(withName: "htFTRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTravelBootsShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTravelBootsShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTravelBootsShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
