import SceneKit
import UIKit

/// Soft HT SoftWaterPumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterPumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWSBlooms(on: root)
        addGWSStems(on: root)
        addGWSLeaves(on: root)
        addGWSBees(on: root)
        addGWSDew(on: root)
        addGWSGrass(on: root)
        addGWSButterfly(on: root)
        addGWSStone(on: root)
        addGWSSoil(on: root)
        addGWSCloth(on: root)
        addGWSBase(on: root)
        addGWSShadow(on: root)
        polishSoftWaterPumpBarnMossCrestMaterials(on: root)
    }

    private static func addGWSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterPumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWSStems(on root: SCNNode) {
        if root.childNode(withName: "htGWSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterPumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterPumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWSBees(on root: SCNNode) {
        if root.childNode(withName: "htGWSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterPumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWSDew(on root: SCNNode) {
        if root.childNode(withName: "htGWSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterPumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterPumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterPumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWSStone(on root: SCNNode) {
        if root.childNode(withName: "htGWSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterPumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterPumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterPumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWSBase(on root: SCNNode) {
        if root.childNode(withName: "htGWSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterPumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterPumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterPumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
