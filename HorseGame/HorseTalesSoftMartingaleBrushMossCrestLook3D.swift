import SceneKit
import UIKit

/// Soft HT SoftMartingaleBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYABlooms(on: root)
        addHYAStems(on: root)
        addHYALeaves(on: root)
        addHYABees(on: root)
        addHYADew(on: root)
        addHYAGrass(on: root)
        addHYAButterfly(on: root)
        addHYAStone(on: root)
        addHYASoil(on: root)
        addHYACloth(on: root)
        addHYABase(on: root)
        addHYAShadow(on: root)
        polishSoftMartingaleBrushMossCrestMaterials(on: root)
    }

    private static func addHYABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYAStems(on root: SCNNode) {
        if root.childNode(withName: "htHYAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYABees(on root: SCNNode) {
        if root.childNode(withName: "htHYABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYADew(on root: SCNNode) {
        if root.childNode(withName: "htHYADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYAStone(on root: SCNNode) {
        if root.childNode(withName: "htHYAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYASoil(on root: SCNNode) {
        if root.childNode(withName: "htHYASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingaleBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYACloth(on root: SCNNode) {
        if root.childNode(withName: "htHYACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingaleBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYABase(on root: SCNNode) {
        if root.childNode(withName: "htHYABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingaleBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMartingaleBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
