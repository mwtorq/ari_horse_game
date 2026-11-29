import SceneKit
import UIKit

/// Soft HT SoftCarolinaReaperCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarolinaReaperCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCrqBlooms(on: root)
        addCrqStems(on: root)
        addCrqLeaves(on: root)
        addCrqBees(on: root)
        addCrqDew(on: root)
        addCrqGrass(on: root)
        addCrqButterfly(on: root)
        addCrqStone(on: root)
        addCrqSoil(on: root)
        addCrqCloth(on: root)
        addCrqBase(on: root)
        addCrqShadow(on: root)
        polishSoftCarolinaReaperCrestMaterials(on: root)
    }

    private static func addCrqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarolinaReaperCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrqStems(on root: SCNNode) {
        if root.childNode(withName: "htCrqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarolinaReaperCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarolinaReaperCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrqBees(on root: SCNNode) {
        if root.childNode(withName: "htCrqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarolinaReaperCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrqDew(on root: SCNNode) {
        if root.childNode(withName: "htCrqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarolinaReaperCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrqGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarolinaReaperCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarolinaReaperCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrqStone(on root: SCNNode) {
        if root.childNode(withName: "htCrqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarolinaReaperCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrqSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarolinaReaperCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrqCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarolinaReaperCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrqBase(on root: SCNNode) {
        if root.childNode(withName: "htCrqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarolinaReaperCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrqShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCarolinaReaperCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarolinaReaperCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
