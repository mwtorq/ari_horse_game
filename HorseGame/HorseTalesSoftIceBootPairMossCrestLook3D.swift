import SceneKit
import UIKit

/// Soft HT SoftIceBootPairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceBootPairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIABlooms(on: root)
        addCIAStems(on: root)
        addCIALeaves(on: root)
        addCIABees(on: root)
        addCIADew(on: root)
        addCIAGrass(on: root)
        addCIAButterfly(on: root)
        addCIAStone(on: root)
        addCIASoil(on: root)
        addCIACloth(on: root)
        addCIABase(on: root)
        addCIAShadow(on: root)
        polishSoftIceBootPairMossCrestMaterials(on: root)
    }

    private static func addCIABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceBootPairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIAStems(on root: SCNNode) {
        if root.childNode(withName: "htCIAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceBootPairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceBootPairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIABees(on root: SCNNode) {
        if root.childNode(withName: "htCIABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceBootPairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIADew(on root: SCNNode) {
        if root.childNode(withName: "htCIADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceBootPairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceBootPairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceBootPairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIAStone(on root: SCNNode) {
        if root.childNode(withName: "htCIAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceBootPairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIASoil(on root: SCNNode) {
        if root.childNode(withName: "htCIASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIceBootPairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIACloth(on root: SCNNode) {
        if root.childNode(withName: "htCIACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIceBootPairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIABase(on root: SCNNode) {
        if root.childNode(withName: "htCIABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIceBootPairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIceBootPairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceBootPairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
