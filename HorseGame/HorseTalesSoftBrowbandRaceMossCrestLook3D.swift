import SceneKit
import UIKit

/// Soft HT SoftBrowbandRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrowbandRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLWBlooms(on: root)
        addGLWStems(on: root)
        addGLWLeaves(on: root)
        addGLWBees(on: root)
        addGLWDew(on: root)
        addGLWGrass(on: root)
        addGLWButterfly(on: root)
        addGLWStone(on: root)
        addGLWSoil(on: root)
        addGLWCloth(on: root)
        addGLWBase(on: root)
        addGLWShadow(on: root)
        polishSoftBrowbandRaceMossCrestMaterials(on: root)
    }

    private static func addGLWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrowbandRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLWStems(on root: SCNNode) {
        if root.childNode(withName: "htGLWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrowbandRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrowbandRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLWBees(on root: SCNNode) {
        if root.childNode(withName: "htGLWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrowbandRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLWDew(on root: SCNNode) {
        if root.childNode(withName: "htGLWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrowbandRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrowbandRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrowbandRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLWStone(on root: SCNNode) {
        if root.childNode(withName: "htGLWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrowbandRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGLWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBrowbandRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGLWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBrowbandRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLWBase(on root: SCNNode) {
        if root.childNode(withName: "htGLWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBrowbandRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBrowbandRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrowbandRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
