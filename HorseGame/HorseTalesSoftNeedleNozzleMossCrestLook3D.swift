import SceneKit
import UIKit

/// Soft HT SoftNeedleNozzleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleNozzleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERGBlooms(on: root)
        addERGStems(on: root)
        addERGLeaves(on: root)
        addERGBees(on: root)
        addERGDew(on: root)
        addERGGrass(on: root)
        addERGButterfly(on: root)
        addERGStone(on: root)
        addERGSoil(on: root)
        addERGCloth(on: root)
        addERGBase(on: root)
        addERGShadow(on: root)
        polishSoftNeedleNozzleMossCrestMaterials(on: root)
    }

    private static func addERGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleNozzleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERGStems(on root: SCNNode) {
        if root.childNode(withName: "htERGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleNozzleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleNozzleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERGBees(on root: SCNNode) {
        if root.childNode(withName: "htERGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleNozzleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERGDew(on root: SCNNode) {
        if root.childNode(withName: "htERGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleNozzleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERGGrass(on root: SCNNode) {
        if root.childNode(withName: "htERGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleNozzleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleNozzleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERGStone(on root: SCNNode) {
        if root.childNode(withName: "htERGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleNozzleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERGSoil(on root: SCNNode) {
        if root.childNode(withName: "htERGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedleNozzleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERGCloth(on root: SCNNode) {
        if root.childNode(withName: "htERGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedleNozzleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERGBase(on root: SCNNode) {
        if root.childNode(withName: "htERGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedleNozzleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERGShadow(on root: SCNNode) {
        if root.childNode(withName: "htERGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedleNozzleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleNozzleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
