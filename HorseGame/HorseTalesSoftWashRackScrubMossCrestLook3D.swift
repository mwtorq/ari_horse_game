import SceneKit
import UIKit

/// Soft HT SoftWashRackScrubMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackScrubMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFIBlooms(on: root)
        addHFIStems(on: root)
        addHFILeaves(on: root)
        addHFIBees(on: root)
        addHFIDew(on: root)
        addHFIGrass(on: root)
        addHFIButterfly(on: root)
        addHFIStone(on: root)
        addHFISoil(on: root)
        addHFICloth(on: root)
        addHFIBase(on: root)
        addHFIShadow(on: root)
        polishSoftWashRackScrubMossCrestMaterials(on: root)
    }

    private static func addHFIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackScrubMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFIStems(on root: SCNNode) {
        if root.childNode(withName: "htHFIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackScrubMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackScrubMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFIBees(on root: SCNNode) {
        if root.childNode(withName: "htHFIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackScrubMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFIDew(on root: SCNNode) {
        if root.childNode(withName: "htHFIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackScrubMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackScrubMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackScrubMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFIStone(on root: SCNNode) {
        if root.childNode(withName: "htHFIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackScrubMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFISoil(on root: SCNNode) {
        if root.childNode(withName: "htHFISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashRackScrubMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFICloth(on root: SCNNode) {
        if root.childNode(withName: "htHFICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashRackScrubMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFIBase(on root: SCNNode) {
        if root.childNode(withName: "htHFIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashRackScrubMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWashRackScrubMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackScrubMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
