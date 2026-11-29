import SceneKit
import UIKit

/// Soft HT SoftFarrierKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCPBlooms(on: root)
        addCCPStems(on: root)
        addCCPLeaves(on: root)
        addCCPBees(on: root)
        addCCPDew(on: root)
        addCCPGrass(on: root)
        addCCPButterfly(on: root)
        addCCPStone(on: root)
        addCCPSoil(on: root)
        addCCPCloth(on: root)
        addCCPBase(on: root)
        addCCPShadow(on: root)
        polishSoftFarrierKnifeMossCrestMaterials(on: root)
    }

    private static func addCCPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCPStems(on root: SCNNode) {
        if root.childNode(withName: "htCCPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCPBees(on root: SCNNode) {
        if root.childNode(withName: "htCCPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCPDew(on root: SCNNode) {
        if root.childNode(withName: "htCCPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCPStone(on root: SCNNode) {
        if root.childNode(withName: "htCCPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCPBase(on root: SCNNode) {
        if root.childNode(withName: "htCCPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
