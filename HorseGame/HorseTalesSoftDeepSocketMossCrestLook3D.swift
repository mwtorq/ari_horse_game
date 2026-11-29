import SceneKit
import UIKit

/// Soft HT SoftDeepSocketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeepSocketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVOBlooms(on: root)
        addCVOStems(on: root)
        addCVOLeaves(on: root)
        addCVOBees(on: root)
        addCVODew(on: root)
        addCVOGrass(on: root)
        addCVOButterfly(on: root)
        addCVOStone(on: root)
        addCVOSoil(on: root)
        addCVOCloth(on: root)
        addCVOBase(on: root)
        addCVOShadow(on: root)
        polishSoftDeepSocketMossCrestMaterials(on: root)
    }

    private static func addCVOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeepSocketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVOStems(on root: SCNNode) {
        if root.childNode(withName: "htCVOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeepSocketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeepSocketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVOBees(on root: SCNNode) {
        if root.childNode(withName: "htCVOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeepSocketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVODew(on root: SCNNode) {
        if root.childNode(withName: "htCVODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeepSocketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeepSocketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeepSocketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVOStone(on root: SCNNode) {
        if root.childNode(withName: "htCVOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeepSocketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDeepSocketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDeepSocketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVOBase(on root: SCNNode) {
        if root.childNode(withName: "htCVOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDeepSocketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDeepSocketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeepSocketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
