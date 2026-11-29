import SceneKit
import UIKit

/// Soft HT SoftIodineWipeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIodineWipeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIQBlooms(on: root)
        addCIQStems(on: root)
        addCIQLeaves(on: root)
        addCIQBees(on: root)
        addCIQDew(on: root)
        addCIQGrass(on: root)
        addCIQButterfly(on: root)
        addCIQStone(on: root)
        addCIQSoil(on: root)
        addCIQCloth(on: root)
        addCIQBase(on: root)
        addCIQShadow(on: root)
        polishSoftIodineWipeMossCrestMaterials(on: root)
    }

    private static func addCIQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softIodineWipeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIQStems(on root: SCNNode) {
        if root.childNode(withName: "htCIQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softIodineWipeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softIodineWipeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIQBees(on root: SCNNode) {
        if root.childNode(withName: "htCIQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softIodineWipeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIQDew(on root: SCNNode) {
        if root.childNode(withName: "htCIQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softIodineWipeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softIodineWipeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softIodineWipeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIQStone(on root: SCNNode) {
        if root.childNode(withName: "htCIQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softIodineWipeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIodineWipeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIodineWipeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIQBase(on root: SCNNode) {
        if root.childNode(withName: "htCIQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIodineWipeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softIodineWipeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIodineWipeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
