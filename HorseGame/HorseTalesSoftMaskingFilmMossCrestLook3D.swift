import SceneKit
import UIKit

/// Soft HT SoftMaskingFilmMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMaskingFilmMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOQBlooms(on: root)
        addEOQStems(on: root)
        addEOQLeaves(on: root)
        addEOQBees(on: root)
        addEOQDew(on: root)
        addEOQGrass(on: root)
        addEOQButterfly(on: root)
        addEOQStone(on: root)
        addEOQSoil(on: root)
        addEOQCloth(on: root)
        addEOQBase(on: root)
        addEOQShadow(on: root)
        polishSoftMaskingFilmMossCrestMaterials(on: root)
    }

    private static func addEOQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMaskingFilmMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOQStems(on root: SCNNode) {
        if root.childNode(withName: "htEOQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMaskingFilmMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMaskingFilmMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOQBees(on root: SCNNode) {
        if root.childNode(withName: "htEOQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMaskingFilmMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOQDew(on root: SCNNode) {
        if root.childNode(withName: "htEOQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMaskingFilmMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMaskingFilmMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMaskingFilmMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOQStone(on root: SCNNode) {
        if root.childNode(withName: "htEOQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMaskingFilmMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMaskingFilmMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMaskingFilmMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOQBase(on root: SCNNode) {
        if root.childNode(withName: "htEOQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMaskingFilmMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMaskingFilmMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMaskingFilmMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
