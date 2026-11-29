import SceneKit
import UIKit

/// Soft HT SoftGroundTieMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundTieMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNPBlooms(on: root)
        addCNPStems(on: root)
        addCNPLeaves(on: root)
        addCNPBees(on: root)
        addCNPDew(on: root)
        addCNPGrass(on: root)
        addCNPButterfly(on: root)
        addCNPStone(on: root)
        addCNPSoil(on: root)
        addCNPCloth(on: root)
        addCNPBase(on: root)
        addCNPShadow(on: root)
        polishSoftGroundTieMossCrestMaterials(on: root)
    }

    private static func addCNPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNPBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundTieMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNPStems(on root: SCNNode) {
        if root.childNode(withName: "htCNPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNPStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundTieMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNPLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundTieMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNPBees(on root: SCNNode) {
        if root.childNode(withName: "htCNPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNPBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundTieMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNPDew(on root: SCNNode) {
        if root.childNode(withName: "htCNPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNPDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundTieMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNPGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundTieMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNPButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundTieMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNPStone(on root: SCNNode) {
        if root.childNode(withName: "htCNPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNPStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundTieMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNPSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroundTieMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNPCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroundTieMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNPBase(on root: SCNNode) {
        if root.childNode(withName: "htCNPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNPBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroundTieMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNPShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroundTieMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundTieMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
