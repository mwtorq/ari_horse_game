import SceneKit
import UIKit

/// Soft HT SoftFuracinHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFuracinHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDFBlooms(on: root)
        addFDFStems(on: root)
        addFDFLeaves(on: root)
        addFDFBees(on: root)
        addFDFDew(on: root)
        addFDFGrass(on: root)
        addFDFButterfly(on: root)
        addFDFStone(on: root)
        addFDFSoil(on: root)
        addFDFCloth(on: root)
        addFDFBase(on: root)
        addFDFShadow(on: root)
        polishSoftFuracinHoofMossCrestMaterials(on: root)
    }

    private static func addFDFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFuracinHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDFStems(on root: SCNNode) {
        if root.childNode(withName: "htFDFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFuracinHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFuracinHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDFBees(on root: SCNNode) {
        if root.childNode(withName: "htFDFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFuracinHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDFDew(on root: SCNNode) {
        if root.childNode(withName: "htFDFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFuracinHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFuracinHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFuracinHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDFStone(on root: SCNNode) {
        if root.childNode(withName: "htFDFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFuracinHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFuracinHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFuracinHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDFBase(on root: SCNNode) {
        if root.childNode(withName: "htFDFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFuracinHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFuracinHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFuracinHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
