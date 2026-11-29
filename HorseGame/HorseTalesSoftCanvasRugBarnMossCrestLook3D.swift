import SceneKit
import UIKit

/// Soft HT SoftCanvasRugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanvasRugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHLBlooms(on: root)
        addFHLStems(on: root)
        addFHLLeaves(on: root)
        addFHLBees(on: root)
        addFHLDew(on: root)
        addFHLGrass(on: root)
        addFHLButterfly(on: root)
        addFHLStone(on: root)
        addFHLSoil(on: root)
        addFHLCloth(on: root)
        addFHLBase(on: root)
        addFHLShadow(on: root)
        polishSoftCanvasRugBarnMossCrestMaterials(on: root)
    }

    private static func addFHLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanvasRugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHLStems(on root: SCNNode) {
        if root.childNode(withName: "htFHLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanvasRugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanvasRugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHLBees(on root: SCNNode) {
        if root.childNode(withName: "htFHLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanvasRugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHLDew(on root: SCNNode) {
        if root.childNode(withName: "htFHLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanvasRugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanvasRugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanvasRugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHLStone(on root: SCNNode) {
        if root.childNode(withName: "htFHLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanvasRugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanvasRugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanvasRugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHLBase(on root: SCNNode) {
        if root.childNode(withName: "htFHLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanvasRugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanvasRugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanvasRugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
