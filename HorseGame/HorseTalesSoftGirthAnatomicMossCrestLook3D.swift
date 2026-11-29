import SceneKit
import UIKit

/// Soft HT SoftGirthAnatomicMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthAnatomicMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVIBlooms(on: root)
        addHVIStems(on: root)
        addHVILeaves(on: root)
        addHVIBees(on: root)
        addHVIDew(on: root)
        addHVIGrass(on: root)
        addHVIButterfly(on: root)
        addHVIStone(on: root)
        addHVISoil(on: root)
        addHVICloth(on: root)
        addHVIBase(on: root)
        addHVIShadow(on: root)
        polishSoftGirthAnatomicMossCrestMaterials(on: root)
    }

    private static func addHVIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthAnatomicMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVIStems(on root: SCNNode) {
        if root.childNode(withName: "htHVIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthAnatomicMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthAnatomicMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVIBees(on root: SCNNode) {
        if root.childNode(withName: "htHVIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthAnatomicMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVIDew(on root: SCNNode) {
        if root.childNode(withName: "htHVIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthAnatomicMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthAnatomicMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthAnatomicMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVIStone(on root: SCNNode) {
        if root.childNode(withName: "htHVIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthAnatomicMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVISoil(on root: SCNNode) {
        if root.childNode(withName: "htHVISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthAnatomicMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVICloth(on root: SCNNode) {
        if root.childNode(withName: "htHVICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthAnatomicMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVIBase(on root: SCNNode) {
        if root.childNode(withName: "htHVIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthAnatomicMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthAnatomicMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthAnatomicMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
