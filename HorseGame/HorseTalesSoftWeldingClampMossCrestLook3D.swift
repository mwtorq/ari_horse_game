import SceneKit
import UIKit

/// Soft HT SoftWeldingClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeldingClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXFBlooms(on: root)
        addCXFStems(on: root)
        addCXFLeaves(on: root)
        addCXFBees(on: root)
        addCXFDew(on: root)
        addCXFGrass(on: root)
        addCXFButterfly(on: root)
        addCXFStone(on: root)
        addCXFSoil(on: root)
        addCXFCloth(on: root)
        addCXFBase(on: root)
        addCXFShadow(on: root)
        polishSoftWeldingClampMossCrestMaterials(on: root)
    }

    private static func addCXFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeldingClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXFStems(on root: SCNNode) {
        if root.childNode(withName: "htCXFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeldingClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeldingClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXFBees(on root: SCNNode) {
        if root.childNode(withName: "htCXFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeldingClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXFDew(on root: SCNNode) {
        if root.childNode(withName: "htCXFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeldingClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeldingClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeldingClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXFStone(on root: SCNNode) {
        if root.childNode(withName: "htCXFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeldingClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeldingClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeldingClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXFBase(on root: SCNNode) {
        if root.childNode(withName: "htCXFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeldingClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWeldingClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeldingClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
