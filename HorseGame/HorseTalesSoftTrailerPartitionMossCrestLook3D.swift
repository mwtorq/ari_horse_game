import SceneKit
import UIKit

/// Soft HT SoftTrailerPartitionMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerPartitionMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUJBlooms(on: root)
        addFUJStems(on: root)
        addFUJLeaves(on: root)
        addFUJBees(on: root)
        addFUJDew(on: root)
        addFUJGrass(on: root)
        addFUJButterfly(on: root)
        addFUJStone(on: root)
        addFUJSoil(on: root)
        addFUJCloth(on: root)
        addFUJBase(on: root)
        addFUJShadow(on: root)
        polishSoftTrailerPartitionMossCrestMaterials(on: root)
    }

    private static func addFUJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerPartitionMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUJStems(on root: SCNNode) {
        if root.childNode(withName: "htFUJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerPartitionMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerPartitionMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUJBees(on root: SCNNode) {
        if root.childNode(withName: "htFUJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerPartitionMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUJDew(on root: SCNNode) {
        if root.childNode(withName: "htFUJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerPartitionMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerPartitionMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerPartitionMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUJStone(on root: SCNNode) {
        if root.childNode(withName: "htFUJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerPartitionMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrailerPartitionMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrailerPartitionMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUJBase(on root: SCNNode) {
        if root.childNode(withName: "htFUJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrailerPartitionMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrailerPartitionMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerPartitionMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
