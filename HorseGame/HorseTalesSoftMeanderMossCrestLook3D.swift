import SceneKit
import UIKit

/// Soft HT SoftMeanderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMeanderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEimBlooms(on: root)
        addEimStems(on: root)
        addEimLeaves(on: root)
        addEimBees(on: root)
        addEimDew(on: root)
        addEimGrass(on: root)
        addEimButterfly(on: root)
        addEimStone(on: root)
        addEimSoil(on: root)
        addEimCloth(on: root)
        addEimBase(on: root)
        addEimShadow(on: root)
        polishSoftMeanderMossCrestMaterials(on: root)
    }

    private static func addEimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEimBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMeanderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEimStems(on root: SCNNode) {
        if root.childNode(withName: "htEimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEimStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMeanderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEimLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMeanderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEimBees(on root: SCNNode) {
        if root.childNode(withName: "htEimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEimBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMeanderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEimDew(on root: SCNNode) {
        if root.childNode(withName: "htEimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEimDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMeanderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEimGrass(on root: SCNNode) {
        if root.childNode(withName: "htEimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEimGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMeanderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEimButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMeanderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEimStone(on root: SCNNode) {
        if root.childNode(withName: "htEimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEimStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMeanderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEimSoil(on root: SCNNode) {
        if root.childNode(withName: "htEimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEimSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMeanderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEimCloth(on root: SCNNode) {
        if root.childNode(withName: "htEimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEimCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMeanderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEimBase(on root: SCNNode) {
        if root.childNode(withName: "htEimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEimBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMeanderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEimShadow(on root: SCNNode) {
        if root.childNode(withName: "htEimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEimShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMeanderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMeanderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
