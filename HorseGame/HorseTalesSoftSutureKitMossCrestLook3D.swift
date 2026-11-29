import SceneKit
import UIKit

/// Soft HT SoftSutureKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSutureKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJOBlooms(on: root)
        addCJOStems(on: root)
        addCJOLeaves(on: root)
        addCJOBees(on: root)
        addCJODew(on: root)
        addCJOGrass(on: root)
        addCJOButterfly(on: root)
        addCJOStone(on: root)
        addCJOSoil(on: root)
        addCJOCloth(on: root)
        addCJOBase(on: root)
        addCJOShadow(on: root)
        polishSoftSutureKitMossCrestMaterials(on: root)
    }

    private static func addCJOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSutureKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJOStems(on root: SCNNode) {
        if root.childNode(withName: "htCJOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSutureKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSutureKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJOBees(on root: SCNNode) {
        if root.childNode(withName: "htCJOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSutureKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJODew(on root: SCNNode) {
        if root.childNode(withName: "htCJODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSutureKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJOGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSutureKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSutureKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJOStone(on root: SCNNode) {
        if root.childNode(withName: "htCJOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSutureKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJOSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSutureKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJOCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSutureKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJOBase(on root: SCNNode) {
        if root.childNode(withName: "htCJOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSutureKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJOShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSutureKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSutureKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
