import SceneKit
import UIKit

/// Soft HT SoftSoundSystemBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoundSystemBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGISBlooms(on: root)
        addGISStems(on: root)
        addGISLeaves(on: root)
        addGISBees(on: root)
        addGISDew(on: root)
        addGISGrass(on: root)
        addGISButterfly(on: root)
        addGISStone(on: root)
        addGISSoil(on: root)
        addGISCloth(on: root)
        addGISBase(on: root)
        addGISShadow(on: root)
        polishSoftSoundSystemBarnMossCrestMaterials(on: root)
    }

    private static func addGISBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGISBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGISBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoundSystemBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGISStems(on root: SCNNode) {
        if root.childNode(withName: "htGISStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGISStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoundSystemBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGISLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGISLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGISLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoundSystemBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGISBees(on root: SCNNode) {
        if root.childNode(withName: "htGISBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGISBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoundSystemBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGISDew(on root: SCNNode) {
        if root.childNode(withName: "htGISDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGISDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoundSystemBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGISGrass(on root: SCNNode) {
        if root.childNode(withName: "htGISGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGISGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoundSystemBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGISButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGISButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGISButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoundSystemBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGISStone(on root: SCNNode) {
        if root.childNode(withName: "htGISStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGISStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoundSystemBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGISSoil(on root: SCNNode) {
        if root.childNode(withName: "htGISSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGISSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSoundSystemBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGISCloth(on root: SCNNode) {
        if root.childNode(withName: "htGISCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGISCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSoundSystemBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGISBase(on root: SCNNode) {
        if root.childNode(withName: "htGISBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGISBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSoundSystemBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGISShadow(on root: SCNNode) {
        if root.childNode(withName: "htGISShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGISShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSoundSystemBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoundSystemBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
