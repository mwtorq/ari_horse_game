import SceneKit
import UIKit

/// Soft HT SoftSpiralUpcutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpiralUpcutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFCBlooms(on: root)
        addDFCStems(on: root)
        addDFCLeaves(on: root)
        addDFCBees(on: root)
        addDFCDew(on: root)
        addDFCGrass(on: root)
        addDFCButterfly(on: root)
        addDFCStone(on: root)
        addDFCSoil(on: root)
        addDFCCloth(on: root)
        addDFCBase(on: root)
        addDFCShadow(on: root)
        polishSoftSpiralUpcutMossCrestMaterials(on: root)
    }

    private static func addDFCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpiralUpcutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFCStems(on root: SCNNode) {
        if root.childNode(withName: "htDFCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpiralUpcutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpiralUpcutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFCBees(on root: SCNNode) {
        if root.childNode(withName: "htDFCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpiralUpcutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFCDew(on root: SCNNode) {
        if root.childNode(withName: "htDFCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpiralUpcutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpiralUpcutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpiralUpcutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFCStone(on root: SCNNode) {
        if root.childNode(withName: "htDFCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpiralUpcutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpiralUpcutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpiralUpcutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFCBase(on root: SCNNode) {
        if root.childNode(withName: "htDFCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpiralUpcutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpiralUpcutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpiralUpcutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
