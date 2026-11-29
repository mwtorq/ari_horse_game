import SceneKit
import UIKit

/// Soft HT SoftBarnSpaceHeaterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnSpaceHeaterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQDBlooms(on: root)
        addGQDStems(on: root)
        addGQDLeaves(on: root)
        addGQDBees(on: root)
        addGQDDew(on: root)
        addGQDGrass(on: root)
        addGQDButterfly(on: root)
        addGQDStone(on: root)
        addGQDSoil(on: root)
        addGQDCloth(on: root)
        addGQDBase(on: root)
        addGQDShadow(on: root)
        polishSoftBarnSpaceHeaterMossCrestMaterials(on: root)
    }

    private static func addGQDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnSpaceHeaterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQDStems(on root: SCNNode) {
        if root.childNode(withName: "htGQDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnSpaceHeaterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnSpaceHeaterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQDBees(on root: SCNNode) {
        if root.childNode(withName: "htGQDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnSpaceHeaterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQDDew(on root: SCNNode) {
        if root.childNode(withName: "htGQDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnSpaceHeaterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnSpaceHeaterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnSpaceHeaterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQDStone(on root: SCNNode) {
        if root.childNode(withName: "htGQDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnSpaceHeaterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnSpaceHeaterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnSpaceHeaterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQDBase(on root: SCNNode) {
        if root.childNode(withName: "htGQDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnSpaceHeaterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnSpaceHeaterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnSpaceHeaterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
