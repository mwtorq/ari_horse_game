import SceneKit
import UIKit

/// Soft HT SoftHoofBufferMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofBufferMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEYBlooms(on: root)
        addCEYStems(on: root)
        addCEYLeaves(on: root)
        addCEYBees(on: root)
        addCEYDew(on: root)
        addCEYGrass(on: root)
        addCEYButterfly(on: root)
        addCEYStone(on: root)
        addCEYSoil(on: root)
        addCEYCloth(on: root)
        addCEYBase(on: root)
        addCEYShadow(on: root)
        polishSoftHoofBufferMossCrestMaterials(on: root)
    }

    private static func addCEYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofBufferMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEYStems(on root: SCNNode) {
        if root.childNode(withName: "htCEYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofBufferMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofBufferMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEYBees(on root: SCNNode) {
        if root.childNode(withName: "htCEYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofBufferMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEYDew(on root: SCNNode) {
        if root.childNode(withName: "htCEYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofBufferMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofBufferMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofBufferMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEYStone(on root: SCNNode) {
        if root.childNode(withName: "htCEYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofBufferMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofBufferMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofBufferMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEYBase(on root: SCNNode) {
        if root.childNode(withName: "htCEYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofBufferMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHoofBufferMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofBufferMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
