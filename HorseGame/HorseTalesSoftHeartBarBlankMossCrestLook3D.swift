import SceneKit
import UIKit

/// Soft HT SoftHeartBarBlankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeartBarBlankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFOBlooms(on: root)
        addCFOStems(on: root)
        addCFOLeaves(on: root)
        addCFOBees(on: root)
        addCFODew(on: root)
        addCFOGrass(on: root)
        addCFOButterfly(on: root)
        addCFOStone(on: root)
        addCFOSoil(on: root)
        addCFOCloth(on: root)
        addCFOBase(on: root)
        addCFOShadow(on: root)
        polishSoftHeartBarBlankMossCrestMaterials(on: root)
    }

    private static func addCFOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeartBarBlankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFOStems(on root: SCNNode) {
        if root.childNode(withName: "htCFOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeartBarBlankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeartBarBlankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFOBees(on root: SCNNode) {
        if root.childNode(withName: "htCFOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeartBarBlankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFODew(on root: SCNNode) {
        if root.childNode(withName: "htCFODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeartBarBlankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeartBarBlankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeartBarBlankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFOStone(on root: SCNNode) {
        if root.childNode(withName: "htCFOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeartBarBlankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHeartBarBlankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHeartBarBlankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFOBase(on root: SCNNode) {
        if root.childNode(withName: "htCFOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHeartBarBlankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHeartBarBlankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeartBarBlankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
