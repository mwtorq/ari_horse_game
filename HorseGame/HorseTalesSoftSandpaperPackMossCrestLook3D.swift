import SceneKit
import UIKit

/// Soft HT SoftSandpaperPackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandpaperPackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTVBlooms(on: root)
        addCTVStems(on: root)
        addCTVLeaves(on: root)
        addCTVBees(on: root)
        addCTVDew(on: root)
        addCTVGrass(on: root)
        addCTVButterfly(on: root)
        addCTVStone(on: root)
        addCTVSoil(on: root)
        addCTVCloth(on: root)
        addCTVBase(on: root)
        addCTVShadow(on: root)
        polishSoftSandpaperPackMossCrestMaterials(on: root)
    }

    private static func addCTVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandpaperPackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTVStems(on root: SCNNode) {
        if root.childNode(withName: "htCTVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandpaperPackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandpaperPackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTVBees(on root: SCNNode) {
        if root.childNode(withName: "htCTVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandpaperPackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTVDew(on root: SCNNode) {
        if root.childNode(withName: "htCTVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandpaperPackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandpaperPackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandpaperPackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTVStone(on root: SCNNode) {
        if root.childNode(withName: "htCTVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandpaperPackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandpaperPackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandpaperPackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTVBase(on root: SCNNode) {
        if root.childNode(withName: "htCTVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandpaperPackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandpaperPackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandpaperPackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
