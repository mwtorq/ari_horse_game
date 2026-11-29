import SceneKit
import UIKit

/// Soft HT SoftInfraredLampBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInfraredLampBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIFBlooms(on: root)
        addGIFStems(on: root)
        addGIFLeaves(on: root)
        addGIFBees(on: root)
        addGIFDew(on: root)
        addGIFGrass(on: root)
        addGIFButterfly(on: root)
        addGIFStone(on: root)
        addGIFSoil(on: root)
        addGIFCloth(on: root)
        addGIFBase(on: root)
        addGIFShadow(on: root)
        polishSoftInfraredLampBarnMossCrestMaterials(on: root)
    }

    private static func addGIFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softInfraredLampBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIFStems(on root: SCNNode) {
        if root.childNode(withName: "htGIFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softInfraredLampBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softInfraredLampBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIFBees(on root: SCNNode) {
        if root.childNode(withName: "htGIFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softInfraredLampBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIFDew(on root: SCNNode) {
        if root.childNode(withName: "htGIFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softInfraredLampBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softInfraredLampBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softInfraredLampBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIFStone(on root: SCNNode) {
        if root.childNode(withName: "htGIFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softInfraredLampBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInfraredLampBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInfraredLampBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIFBase(on root: SCNNode) {
        if root.childNode(withName: "htGIFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInfraredLampBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softInfraredLampBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInfraredLampBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
