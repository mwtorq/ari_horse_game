import SceneKit
import UIKit

/// Soft HT SoftStallCardShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallCardShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTZBlooms(on: root)
        addFTZStems(on: root)
        addFTZLeaves(on: root)
        addFTZBees(on: root)
        addFTZDew(on: root)
        addFTZGrass(on: root)
        addFTZButterfly(on: root)
        addFTZStone(on: root)
        addFTZSoil(on: root)
        addFTZCloth(on: root)
        addFTZBase(on: root)
        addFTZShadow(on: root)
        polishSoftStallCardShowMossCrestMaterials(on: root)
    }

    private static func addFTZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallCardShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTZStems(on root: SCNNode) {
        if root.childNode(withName: "htFTZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallCardShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallCardShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTZBees(on root: SCNNode) {
        if root.childNode(withName: "htFTZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallCardShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTZDew(on root: SCNNode) {
        if root.childNode(withName: "htFTZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallCardShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallCardShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallCardShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTZStone(on root: SCNNode) {
        if root.childNode(withName: "htFTZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallCardShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallCardShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallCardShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTZBase(on root: SCNNode) {
        if root.childNode(withName: "htFTZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallCardShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallCardShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallCardShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
