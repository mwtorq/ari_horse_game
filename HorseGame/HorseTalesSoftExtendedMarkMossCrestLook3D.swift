import SceneKit
import UIKit

/// Soft HT SoftExtendedMarkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftExtendedMarkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPFBlooms(on: root)
        addFPFStems(on: root)
        addFPFLeaves(on: root)
        addFPFBees(on: root)
        addFPFDew(on: root)
        addFPFGrass(on: root)
        addFPFButterfly(on: root)
        addFPFStone(on: root)
        addFPFSoil(on: root)
        addFPFCloth(on: root)
        addFPFBase(on: root)
        addFPFShadow(on: root)
        polishSoftExtendedMarkMossCrestMaterials(on: root)
    }

    private static func addFPFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softExtendedMarkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPFStems(on root: SCNNode) {
        if root.childNode(withName: "htFPFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softExtendedMarkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softExtendedMarkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPFBees(on root: SCNNode) {
        if root.childNode(withName: "htFPFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softExtendedMarkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPFDew(on root: SCNNode) {
        if root.childNode(withName: "htFPFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softExtendedMarkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softExtendedMarkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softExtendedMarkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPFStone(on root: SCNNode) {
        if root.childNode(withName: "htFPFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softExtendedMarkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softExtendedMarkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softExtendedMarkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPFBase(on root: SCNNode) {
        if root.childNode(withName: "htFPFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softExtendedMarkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softExtendedMarkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftExtendedMarkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
